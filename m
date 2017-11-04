From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] matrix-synapse: create and connect to local postgresql db
Date: Sat, 04 Nov 2017 02:49:28 +0000
Message-ID: <31223.c341866744@nixpkgs.nixlore.dev>
In-Reply-To: <31223@nixpkgs.nixlore.dev>
References: <31223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31223#issuecomment-341866744
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And yeah, I'm using it on my home server.  I switched my VPS to this config, shut down matrix-synapse, ran `synapse_port_db`, and it seems to be working properly.

The database setup is based on how other PG dependants (gitlab, mattermost) do it.
