From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openldap: Fix quoting of log level
Date: Thu, 07 Mar 2019 13:21:12 +0000
Message-ID: <57020.c470522581@nixpkgs.nixlore.dev>
In-Reply-To: <57020@nixpkgs.nixlore.dev>
References: <57020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57020#issuecomment-470522581
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, I just tested passing -d "acl trace" and slapd said

  unrecognized log level "acl trace"

Where is it documented that it should be able to take string values like that, like the nixos module example says?
