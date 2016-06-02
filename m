From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Unity3D package
Date: Thu, 02 Jun 2016 14:33:16 +0000
Message-ID: <15793.c223310381@nixpkgs.nixlore.dev>
In-Reply-To: <15793@nixpkgs.nixlore.dev>
References: <15793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15793#issuecomment-223310381
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. From the log it throws some exception and actually fails on trying to run a bug reporter tool. I'll try to fix it, but I don't know the cause of the actual NULL pointer exception -- looks like something inside of Unity...
