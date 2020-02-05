From: "eonpatapon" <eonpatapon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] New package : fluxboxlauncher
Date: Wed, 05 Feb 2020 20:45:45 +0000
Message-ID: <78492.c582603897@nixpkgs.nixlore.dev>
In-Reply-To: <78492@nixpkgs.nixlore.dev>
References: <78492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78492#issuecomment-582603897
X-GitHub-Login: eonpatapon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The commit message should be: `fluxboxlauncher: init at 0.2`

I tested the build which works ok, but there is some missing runtime dependencies. When I click on 'search an application':
```
sh: rox: command not found
```
