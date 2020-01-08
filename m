From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.gitlab crash with external db
Date: Wed, 08 Jan 2020 10:18:00 +0000
Message-ID: <77285.c571983453@nixpkgs.nixlore.dev>
In-Reply-To: <77285@nixpkgs.nixlore.dev>
References: <77285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77285#issuecomment-571983453
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@neumantm Looks like the connection is refused by the server. Could you check that you've set up the correct permissions on the PostgreSQL server side and try connecting manually to it from the GitLab host?
