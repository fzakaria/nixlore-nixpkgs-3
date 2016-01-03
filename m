From: "badmutex" <badmutex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: samba: documentation typo
Date: Sun, 03 Jan 2016 19:06:44 +0000
Message-ID: <12112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12112
X-GitHub-Login: badmutex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Typo in `Description` for `services.samba.syncPasswordsByPam`: `s/yave/have/`.

I'll be able to fix it, but noting here for future reference.
# Version

`15.09.784.7b85b8a (Dingo)`
# Full output

```
$ nixos-option services.samba.syncPasswordsByPam                                                                                                                                                                       
Value:                                                                                                                                                                                                                                       
false                                                                                                                                                                                                                                        

Default:                                                                                                                                                                                                                                     
false                                                                                                                                                                                                                                        

Description:                                                                                                                                                                                                                                 

Enabling this will add a line directly after pam_unix.so.                                                                                                                                                                                    
Whenever a password is changed the samba password will be updated as well.                                                                                                                                                                   
However you still yave to add the samba password once using smbpasswd -a user                                                                                                                                                                
If you don't want to maintain an extra pwd database you still can send plain text                                                                                                                                                            
passwords which is not secure.                                                                                                                                                                                                               

Declared by:                                                                                                                                                                                                                                 
  "/nix/store/7692n8hj4nwcyl9nrrcb58401vha95ik-nixos-15.09.784.7b85b8a/nixos/nixpkgs/nixos/modules/services/network-f                                                                                                                        
ilesystems/samba.nix"                                                                                                                                                                                                                        

Defined by:                                                                                                                                                                                                                                  
  "/nix/store/7692n8hj4nwcyl9nrrcb58401vha95ik-nixos-15.09.784.7b85b8a/nixos/nixpkgs/nixos/modules/services/network-f                                                                                                                        
ilesystems/samba.nix"
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/12112
