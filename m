From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.03] graylog: 2.4.3 -> 2.4.4
Date: Sun, 13 May 2018 18:47:21 +0000
Message-ID: <40450.c388647549@nixpkgs.nixlore.dev>
In-Reply-To: <40450@nixpkgs.nixlore.dev>
References: <40450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40450#issuecomment-388647549
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I actually think that only the version bump should be backported. The second commit makes the package unfree on aarch64 due to jre referring to Oracle's implementation.
