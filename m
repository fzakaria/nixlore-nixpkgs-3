From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb: fix build (use pcre-cpp instead of pcre)
Date: Wed, 13 Apr 2016 11:30:24 +0000
Message-ID: <14652.c209377985@nixpkgs.nixlore.dev>
In-Reply-To: <14652@nixpkgs.nixlore.dev>
References: <14652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14652#issuecomment-209377985
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As expected, building mongodb timeouts.
Anyway, the travis buid proves that the fix goes beyond the configure phase.
