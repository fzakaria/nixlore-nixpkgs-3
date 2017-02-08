From: "andrewthad" <andrewthad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elasticsearch-2.4.4 Does Not Load
Date: Wed, 08 Feb 2017 21:59:14 +0000
Message-ID: <22565.c278475275@nixpkgs.nixlore.dev>
In-Reply-To: <22565@nixpkgs.nixlore.dev>
References: <22565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22565#issuecomment-278475275
X-GitHub-Login: andrewthad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, this problem happens when I instead run:

    nix-shell -p elasticsearch2 --run 'ES_HOME=/home/amartin/datastore/elasticsearch-2 elasticsearch'
