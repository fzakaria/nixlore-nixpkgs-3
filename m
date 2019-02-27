From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kodiPlugins: init vfs.{sftp, libarchive}
Date: Wed, 27 Feb 2019 17:17:33 +0000
Message-ID: <56467.r208654575@nixpkgs.nixlore.dev>
In-Reply-To: <56467@nixpkgs.nixlore.dev>
References: <56467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56467#pullrequestreview-208654575
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you break up the addition of these packages into separate commits?
In particular we prefer to have one commit for adding yourself to the maintainers list like:
```
maintainers: add minijackson
```

The attribute to use for the plugins would be
```
kodiPlugins.plugin-name: init at version
```
