From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Verify that X server logs are written to the journal
Date: Thu, 11 May 2017 16:12:31 +0000
Message-ID: <19236.c300839385@nixpkgs.nixlore.dev>
In-Reply-To: <19236@nixpkgs.nixlore.dev>
References: <19236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19236#issuecomment-300839385
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Lightdm still logs to /var/log/X.0.log and /var/log/x-0.log for the X server and /var/log/lightdm.log for itself.
