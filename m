From: "jdemeyer" <jdemeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-2.7.14: Fix #27177 and #25750
Date: Wed, 09 May 2018 12:13:15 +0000
Message-ID: <39555.c387718743@nixpkgs.nixlore.dev>
In-Reply-To: <39555@nixpkgs.nixlore.dev>
References: <39555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39555#issuecomment-387718743
X-GitHub-Login: jdemeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record: we have been using both patches for quite some time in SageMath without any problems. The first one just adds some functionality which didn't exist before and the second one fixes an obvious bug but doesn't change any functionality.
