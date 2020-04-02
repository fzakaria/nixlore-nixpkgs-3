From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] fitnesstrax: init at 0.1.0
Date: Thu, 02 Apr 2020 01:47:43 +0000
Message-ID: <83336.c607574552@nixpkgs.nixlore.dev>
In-Reply-To: <83336@nixpkgs.nixlore.dev>
References: <83336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83336#issuecomment-607574552
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed something up with your deps, which I actually fixed for you https://github.com/NixOS/nixpkgs/pull/83336/commits/a9f12d5f5ab2dd733f3cf43270d87f7e121f8a68.
Only system libs you'd need would have been for `gtk-rs`.
