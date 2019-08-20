From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kronometer: name -> pname, version
Date: Tue, 20 Aug 2019 05:39:09 +0000
Message-ID: <66935.c522861390@nixpkgs.nixlore.dev>
In-Reply-To: <66935@nixpkgs.nixlore.dev>
References: <66935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66935#issuecomment-522861390
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it doesn't appear to change anything in staging

No, but it will need to be rebuilt when staging hits master due to a lot of kde changes currently in staging. So we might as well just merge this as part of that and only build it once.
