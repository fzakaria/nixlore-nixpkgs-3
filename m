From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome: Fix the issue `Using the 'memory' GSettings backend issue`
Date: Wed, 12 Jul 2017 14:56:18 +0000
Message-ID: <26113.c314795935@nixpkgs.nixlore.dev>
In-Reply-To: <26113@nixpkgs.nixlore.dev>
References: <26113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26113#issuecomment-314795935
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good but I still see

```
telepathy-idle[2133]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

Edit: Apparently, GNOME Control Center is not fixed either:

```
gnome-control-c[1351]: Using the 'memory' GSettings backend.  Your settings will not be saved or shared with other applications.
```

Edit′: GNOME Contacts are broken too.
