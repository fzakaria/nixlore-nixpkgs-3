From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] displayManager module: Add assertion to have at least one session
Date: Thu, 03 Dec 2015 09:39:59 +0000
Message-ID: <11425.c161568595@nixpkgs.nixlore.dev>
In-Reply-To: <11425@nixpkgs.nixlore.dev>
References: <11425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11425#issuecomment-161568595
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The assert fails even if X is not enabled, or if the user has an .xsession... am I right?
