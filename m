From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] types: added someOf
Date: Fri, 22 Jan 2016 09:38:41 +0000
Message-ID: <12534.c173861985@nixpkgs.nixlore.dev>
In-Reply-To: <12534@nixpkgs.nixlore.dev>
References: <12534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12534#issuecomment-173861985
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the `meta` field approach sound like the best one!
Just to be sure, it is fine to freely add custom `meta` fields in such cases, and there is no need to declare them anywhere beside in the derivation, right?
