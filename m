From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/datadog-agent: Fix type of use_dogstatsd
Date: Fri, 24 Aug 2018 19:28:38 +0000
Message-ID: <45587.c415859607@nixpkgs.nixlore.dev>
In-Reply-To: <45587@nixpkgs.nixlore.dev>
References: <45587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45587#issuecomment-415859607
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good catch, LGTM!

YAML really is a terrible format with all these weird, sharp edges (check the full list of strings that are parsed into booleans!) ...
