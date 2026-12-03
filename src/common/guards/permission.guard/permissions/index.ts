import { PermissionManagerFileElement } from './permission-manager-file-element';
import { PermissionManagerUser } from './permission-manager-user';

export const PermissionManager = {
  ...PermissionManagerUser,
  ...PermissionManagerFileElement,
};
