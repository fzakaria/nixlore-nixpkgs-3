From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guitarix: webkitgtk2 -> webkitgtk
Date: Fri, 03 Mar 2017 16:03:57 +0000
Message-ID: <23390.c283993745@nixpkgs.nixlore.dev>
In-Reply-To: <23390@nixpkgs.nixlore.dev>
References: <23390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23390#issuecomment-283993745
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you can remove `webkit` from `buildInputs` in this state:
```
...
Checking for webkit-1.0                  : not found
...
Use Webkit                               : no
...
```
