From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Correct boost configure phase when enablePython is false
Date: Wed, 03 Jan 2018 20:34:33 +0000
Message-ID: <33393.c355119677@nixpkgs.nixlore.dev>
In-Reply-To: <33393@nixpkgs.nixlore.dev>
References: <33393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33393#issuecomment-355119677
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, this is my bad. It was like that before

Do you think you can keep the order the same to avoid a mass rebuild? Also could you rebase on https://github.com/obsidiansystems/nixpkgs/tree/ericson2314-cross-base (trying to be defensive about pulling commits from master, but maybe this isn't needed post-@GrahamcOfBorg)
