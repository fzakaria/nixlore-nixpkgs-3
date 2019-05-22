From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 6.1.6 -> 6.2.0
Date: Wed, 22 May 2019 15:06:59 +0000
Message-ID: <61882.c494843900@nixpkgs.nixlore.dev>
In-Reply-To: <61882@nixpkgs.nixlore.dev>
References: <61882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61882#issuecomment-494843900
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/grafana/grafana/blob/master/CHANGELOG.md
The most notable breaking changes are:
* Gauge Panel: The suffix / prefix options have been removed from the new Gauge Panel (introduced in v6.0). #16870.
* Plugins: Data source plugins that process hidden queries need to add a "hiddenQueries: true" attribute in plugin.json. #17124
