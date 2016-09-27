From: "rickynils" <rickynils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kibana: 4.5.2 -> 4.6.0
Date: Tue, 27 Sep 2016 18:01:39 +0000
Message-ID: <18277.c249946480@nixpkgs.nixlore.dev>
In-Reply-To: <18277@nixpkgs.nixlore.dev>
References: <18277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18277#issuecomment-249946480
X-GitHub-Login: rickynils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems Kibana 4.6.x requires ElasticSearch 2.4.x, which is not in master or 16.09 (we're still on 2.3.x). For 16.09 I think we should either try to bump ElasticSearch or revert the Kibana update
