From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssh: always enable with-kerberos on darwin
Date: Sun, 09 Oct 2016 12:32:58 +0000
Message-ID: <19387.c252483911@nixpkgs.nixlore.dev>
In-Reply-To: <19387@nixpkgs.nixlore.dev>
References: <19387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19387#issuecomment-252483911
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On our build host this isn't enabled by default (commented out) and I'm pretty sure no one has touched that file, are you sure this is active by default?
