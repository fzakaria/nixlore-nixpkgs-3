From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Fix handling filenames with spaces in "substitute"
Date: Thu, 09 Oct 2014 17:24:48 +0000
Message-ID: <4438.c58545307@nixpkgs.nixlore.dev>
In-Reply-To: <4438@nixpkgs.nixlore.dev>
References: <4438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4438#issuecomment-58545307
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's an echo with constant data, so it shouldn't be a problem. Still I think "echo -n" is less portable (it's not in POSIX) so we should use printf instead.
