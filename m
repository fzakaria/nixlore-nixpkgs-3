From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add shared-mime-info to pcmanfm-qt
Date: Wed, 08 Jan 2020 15:19:32 +0000
Message-ID: <76901.c572116810@nixpkgs.nixlore.dev>
In-Reply-To: <76901@nixpkgs.nixlore.dev>
References: <76901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76901#issuecomment-572116810
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe this behavior comes from the fact that `vscode` is also associated with the `inode/directory` mime type:

```
$ grep MimeType /nix/store/ha1qx43rzpn1ccz30vr6v2iwj0jrr505-vscode-1.41.1/share/applications/code.desktop
MimeType=text/plain;inode/directory;
```

Than it is up to the user to choose his preferred application for opening directories.
