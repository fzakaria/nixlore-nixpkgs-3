From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscodeExtensions.ms-vscode-remote.remote-ssh: 0.48.0 -> 0.50.0
Date: Tue, 31 Mar 2020 03:10:30 +0000
Message-ID: <82487.r384373718@nixpkgs.nixlore.dev>
In-Reply-To: <82487@nixpkgs.nixlore.dev>
References: <82487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82487#pullrequestreview-384373718
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
builds fine

```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-82487]$ nix-build ./nixpkgs/ -A vscode-extensions.ms-vscode-remote
these derivations will be built:
  /nix/store/0amya2q2zsa5vqp70n6aq72nrwp5apmw-ms-vscode-remote-remote-ssh.zip.drv
  /nix/store/9d7ph10a0alxafcwwzjikkjhkvbmc74w-vscode-extension-ms-vscode-remote-remote-ssh-0.50.0.drv
building '/nix/store/0amya2q2zsa5vqp70n6aq72nrwp5apmw-ms-vscode-remote-remote-ssh.zip.drv'...

trying https://ms-vscode-remote.gallery.vsassets.io/_apis/public/gallery/publisher/ms-vscode-remote/extension/remote-ssh/0.50.0/assetbyname/Microsoft.VisualStudio.Services.VSIXPackage
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100  671k  100  671k    0     0   201k      0  0:00:03  0:00:03 --:--:--  201k
building '/nix/store/9d7ph10a0alxafcwwzjikkjhkvbmc74w-vscode-extension-ms-vscode-remote-remote-ssh-0.50.0.drv'...
unpacking sources
unpacking source archive /nix/store/nc1z3z34avqwwyg31lky9q6pil70c8l8-ms-vscode-remote-remote-ssh.zip
source root is extension
setting SOURCE_DATE_EPOCH to timestamp 1583788674 of file extension/README.md
patching sources
configuring
building
installing
post-installation fixup
patching script interpreter paths in /nix/store/20acnnrq02kdfbzy0a17lvq8l96zm6g5-vscode-extension-ms-vscode-remote-remote-ssh-0.50.0
/nix/store/20acnnrq02kdfbzy0a17lvq8l96zm6g5-vscode-extension-ms-vscode-remote-remote-ssh-0.50.0/ms-vscode-remote.remote-ssh/out/utils/terminateProcess.sh: interpreter directive changed from "/bin/bash" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash"
/nix/store/20acnnrq02kdfbzy0a17lvq8l96zm6g5-vscode-extension-ms-vscode-remote-remote-ssh-0.50.0/ms-vscode-remote.remote-ssh/out/local-server/askpass.sh: interpreter directive changed from "/bin/sh" to "/nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/sh"
checking for references to /build/ in /nix/store/20acnnrq02kdfbzy0a17lvq8l96zm6g5-vscode-extension-ms-vscode-remote-remote-ssh-0.50.0...
/nix/store/20acnnrq02kdfbzy0a17lvq8l96zm6g5-vscode-extension-ms-vscode-remote-remote-ssh-0.50.0
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
