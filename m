From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreswan: ignore sign-compare errors
Date: Sat, 01 Oct 2016 17:19:43 +0000
Message-ID: <19129.c250924613@nixpkgs.nixlore.dev>
In-Reply-To: <19129@nixpkgs.nixlore.dev>
References: <19129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19129#issuecomment-250924613
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I didn't know there would be multiple packages affected. Flex-based solution would be best, but I was unable to find any. So far, the best I know are fixes like this PR.
