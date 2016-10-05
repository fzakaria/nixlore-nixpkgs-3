From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tomahawk Segmentation Fault on start
Date: Wed, 05 Oct 2016 15:03:43 +0000
Message-ID: <19238.c251701648@nixpkgs.nixlore.dev>
In-Reply-To: <19238@nixpkgs.nixlore.dev>
References: <19238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19238#issuecomment-251701648
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

is your profile corrupt? can you temporary rename:

```
mv /home/meyer/.local/share/Tomahawk/ /home/meyer/.local/share/Tomahawk-backup
```
