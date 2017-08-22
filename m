From: "mrobbetts" <mrobbetts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openldap: Fix build with LibreSSL.
Date: Tue, 22 Aug 2017 16:21:58 +0000
Message-ID: <28457.c324078672@nixpkgs.nixlore.dev>
In-Reply-To: <28457@nixpkgs.nixlore.dev>
References: <28457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28457#issuecomment-324078672
X-GitHub-Login: mrobbetts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the build failed simply because the output was too big. Glancing quickly, it looks like normal build output to me. Is this type of failure normal?
