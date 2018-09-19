From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnaf-loader: init at 2018-09-10
Date: Wed, 19 Sep 2018 15:05:24 +0000
Message-ID: <46139.c422838901@nixpkgs.nixlore.dev>
In-Reply-To: <46139@nixpkgs.nixlore.dev>
References: <46139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46139#issuecomment-422838901
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that the script relies on relative imports and relative paths to the SQL scripts. I'm not sure how to do that with buildPythonApplication or buildPythonPackage.
