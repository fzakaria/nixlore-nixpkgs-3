From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Programs assume files from nix store writable
Date: Thu, 14 Feb 2019 14:45:31 +0000
Message-ID: <55683.c463652958@nixpkgs.nixlore.dev>
In-Reply-To: <55683@nixpkgs.nixlore.dev>
References: <55683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55683#issuecomment-463652958
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried just changing the files/folder owner and permission with:
```
sudo chown -R davidak ~/.openshot_qt
chmod -R +w ~/.openshot_qt
```
