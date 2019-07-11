From: "cransom" <cransom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: datadog 6: config files saved as JSON instead of YAML
Date: Thu, 11 Jul 2019 20:04:16 +0000
Message-ID: <64449.c510633784@nixpkgs.nixlore.dev>
In-Reply-To: <64449@nixpkgs.nixlore.dev>
References: <64449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64449#issuecomment-510633784
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/63864 has a snippet for correctly configuring a datadog plugin. It's currently broken due to a subtlety in the python that gets injected, but after merge, and you enable the python packages required for the docker plugin, should work as well.  json being used as yaml in this context works.
