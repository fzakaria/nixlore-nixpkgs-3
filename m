From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonfire: init at 0.0.7
Date: Wed, 04 Oct 2017 10:07:39 +0000
Message-ID: <29813.c334109904@nixpkgs.nixlore.dev>
In-Reply-To: <29813@nixpkgs.nixlore.dev>
References: <29813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29813#issuecomment-334109904
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But that would mean `repo` for `src` wouldn't work. Just put "unstable" in `name` then: `name = "${pname}-unstable-${version}";`.
