From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode fails to build due to desktop file validation
Date: Tue, 31 Mar 2020 21:21:23 +0000
Message-ID: <83846.c606882832@nixpkgs.nixlore.dev>
In-Reply-To: <83846@nixpkgs.nixlore.dev>
References: <83846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83846#issuecomment-606882832
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer We just need to `fileValidation = false`. We substitute an absolute path to that icon after it's built. Another option would be to not hardcode the path to it (I think that's possible).
