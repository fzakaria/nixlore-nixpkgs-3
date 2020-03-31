From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode fails to build due to desktop file validation
Date: Tue, 31 Mar 2020 20:40:26 +0000
Message-ID: <83846.c606862684@nixpkgs.nixlore.dev>
In-Reply-To: <83846@nixpkgs.nixlore.dev>
References: <83846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83846#issuecomment-606862684
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

likely, the logic for creating the vscode wrapper just needs to be updated. But I have little to no context on how makeDesktopItem should work :(
