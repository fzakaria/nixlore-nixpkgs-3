From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Undeprecate networking.useDHCP
Date: Sat, 14 Dec 2019 18:21:49 +0000
Message-ID: <75515.c565740281@nixpkgs.nixlore.dev>
In-Reply-To: <75515@nixpkgs.nixlore.dev>
References: <75515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75515#issuecomment-565740281
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In network manager at least there seems to be the "hw" flag, but I suppose with the right values from /proc/ this flag could be recreated

The only problem would be that it'll likely have to happen on runtime, since the config could get built on any machine

![screenshot](https://user-images.githubusercontent.com/7735145/70852880-d4187b00-1ea6-11ea-8228-5e74caf29afa.png)
