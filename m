From: "mbbx6spp" <mbbx6spp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jruby: 1.7.12 -> 1.7.20.1 (update package for CVE patch)
Date: Mon, 22 Jun 2015 18:29:39 +0000
Message-ID: <8463.c114209208@nixpkgs.nixlore.dev>
In-Reply-To: <8463@nixpkgs.nixlore.dev>
References: <8463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8463#issuecomment-114209208
X-GitHub-Login: mbbx6spp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note I intentionally left the existing version of jruby165 pointing to the previous version to avoid breaking existing systems depending on that. (Note the original update to 1.7.12 a year ago bumped the reference `jruby165` to point to 1.7.12, not this change, see https://github.com/NixOS/nixpkgs/pull/2350 for more details).
