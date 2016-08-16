From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pillow: 3.2 -> 3.3
Date: Tue, 16 Aug 2016 12:44:31 +0000
Message-ID: <17773.c240090430@nixpkgs.nixlore.dev>
In-Reply-To: <17773@nixpkgs.nixlore.dev>
References: <17773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17773#issuecomment-240090430
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think travis failed because nova (openstack) depends on both psutil and pillow but one of psutil's tests failed.
