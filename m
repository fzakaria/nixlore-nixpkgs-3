From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_5_2, linux_5_3: fixing nondeterminism
Date: Sat, 21 Sep 2019 19:00:55 +0000
Message-ID: <69222.c533822390@nixpkgs.nixlore.dev>
In-Reply-To: <69222@nixpkgs.nixlore.dev>
References: <69222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69222#issuecomment-533822390
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Regarding testing the result: I successfully booted into a locally built `5.3` and checked the contents of the kheaders archive in sysfs and all the dates are equal.
