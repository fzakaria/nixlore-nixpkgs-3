From: "YorikSar" <YorikSar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sudden onset of cache.nixos errors (curl 22: HTTP 503, 500)
Date: Thu, 14 Sep 2017 19:46:45 +0000
Message-ID: <29391.c329589218@nixpkgs.nixlore.dev>
In-Reply-To: <29391@nixpkgs.nixlore.dev>
References: <29391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29391#issuecomment-329589218
X-GitHub-Login: YorikSar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happens because of issues in AWS us-east-1 region, see http://status.aws.amazon.com/ and #29389.
