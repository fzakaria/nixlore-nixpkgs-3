From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Eclipse 471a
Date: Wed, 18 Oct 2017 18:58:41 +0000
Message-ID: <30547.r70321078@nixpkgs.nixlore.dev>
In-Reply-To: <30547@nixpkgs.nixlore.dev>
References: <30547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30547#pullrequestreview-70321078
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! This looks good in general but you also need to change the eclipse package names. For example, `name = "eclipse-sdk-4.7";` should be updated to `name = "eclipse-sdk-4.7.1a";`, the same holds for the platform package.
