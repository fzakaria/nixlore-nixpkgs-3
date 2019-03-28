From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresqlPackages.pipelinedb: init at 1.0.0-13
Date: Thu, 28 Mar 2019 14:12:38 +0000
Message-ID: <58441.c477612122@nixpkgs.nixlore.dev>
In-Reply-To: <58441@nixpkgs.nixlore.dev>
References: <58441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58441#issuecomment-477612122
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PipelineDB supports PostgreSQL versions 10 and 11, ofborg is failing because currently nixpkgs uses by default PostgreSQL 9.6. I'm not sure how to restrict the supported PostgreSQL versions
