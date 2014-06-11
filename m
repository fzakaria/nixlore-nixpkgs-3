From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thunderbird-bin: update to version 24.6.0
Date: Wed, 11 Jun 2014 21:49:59 +0000
Message-ID: <2900.c45804829@nixpkgs.nixlore.dev>
In-Reply-To: <2900@nixpkgs.nixlore.dev>
References: <2900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2900#issuecomment-45804829
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I re-ran the generator script and got a file with a `sources` list with the same content, but in a different order. So the diff between a new and old generated file is difficult to view. Suggestion: sort the sources list so that the generated file output is deterministic.
