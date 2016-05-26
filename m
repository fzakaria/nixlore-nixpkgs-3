From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] acme: added option `security.acme.preliminarySelfsigned`
Date: Thu, 26 May 2016 17:18:08 +0000
Message-ID: <15562.c221936037@nixpkgs.nixlore.dev>
In-Reply-To: <15562@nixpkgs.nixlore.dev>
References: <15562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15562#issuecomment-221936037
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, added nginx rules to make sure it is started after self-signed certificates are created. Removed the section from the docs where it instructs people to add this themselves.
