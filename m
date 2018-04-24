From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Tue, 24 Apr 2018 10:19:07 +0000
Message-ID: <39304.c383880873@nixpkgs.nixlore.dev>
In-Reply-To: <39304@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#issuecomment-383880873
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda ref your change, it really doesn't make a difference because we don't do anything with the file if ```config == null```. I don't feel particularly strongly about this - either way is fine. Your call as HA maintainer.
