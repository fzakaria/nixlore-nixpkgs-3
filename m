From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] guacamole: init at 0.9.14
Date: Fri, 12 Oct 2018 06:50:29 +0000
Message-ID: <48140.c429223051@nixpkgs.nixlore.dev>
In-Reply-To: <48140@nixpkgs.nixlore.dev>
References: <48140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48140#issuecomment-429223051
X-GitHub-Login: jraygauthier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some possible next steps:

- [ ] use flags for the postgres auth backend

- [ ] automate the creation of the postgress database when used

- [ ] some structured config (port, hostname, etc)
