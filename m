From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxml2: add static output
Date: Wed, 13 Jun 2018 16:52:22 +0000
Message-ID: <41915.c397009057@nixpkgs.nixlore.dev>
In-Reply-To: <41915@nixpkgs.nixlore.dev>
References: <41915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41915#issuecomment-397009057
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have reverted this on staging too in f5c84020ce02b2c52b4dbdae3a63978c670e9acf because it has to be changed anyway. You can submit a new PR for `staging` that moves the static library in `postFixup` if you think that this belongs in Nixpkgs. (Alternatively you can make the static output optional and submit a PR for `master`.)
