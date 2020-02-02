From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confluence: Add support for MySQL driver
Date: Sun, 02 Feb 2020 08:25:26 +0000
Message-ID: <79029.r351926389@nixpkgs.nixlore.dev>
In-Reply-To: <79029@nixpkgs.nixlore.dev>
References: <79029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79029#pullrequestreview-351926389
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks! :+1: But I would not recommend running Confluence with MySQL. Some years ago, we were forced to migrate from MySQL to PostgreSQL (which we wanted to do anyway) because an upgrade failed and we couldn't even import the backup XML into a clean DB with this new Confluence version. We then tried importing the XML with PostgreSQL, which funnily enough worked flawlessly. :)

Reviewed-by: fpletz <fpletz@users.noreply.github.com>
