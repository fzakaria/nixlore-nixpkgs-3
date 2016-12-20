From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus service test fails
Date: Tue, 20 Dec 2016 20:45:34 +0000
Message-ID: <21316.c268354780@nixpkgs.nixlore.dev>
In-Reply-To: <21316@nixpkgs.nixlore.dev>
References: <21316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21316#issuecomment-268354780
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Doh, apparently target_groups got renamed to static_configs in d4599165010f1541219cf32278e21a18ef8db8f7.
