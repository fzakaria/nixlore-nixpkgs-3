From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/geoip-updater: new service
Date: Sun, 08 Jan 2017 12:51:39 +0000
Message-ID: <16027.c271149175@nixpkgs.nixlore.dev>
In-Reply-To: <16027@nixpkgs.nixlore.dev>
References: <16027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16027#issuecomment-271149175
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@danbst: You added one GeoIP2 database to the list (GeoLite2-Country.mmdb.gz). Where did you find it (it's url/name)? Should we add more? A quick look at maxmind.com/geoip indicates a subscription fee for updated databases. Do you have any commens about what we can or cannot add to NixOS?

Because of the one GeoIP2 db in the current module, I removed the word "Legacy" from the service description.
