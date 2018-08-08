From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] restic: add s3CredentialsFile option
Date: Wed, 08 Aug 2018 08:24:15 +0000
Message-ID: <41343.c411327831@nixpkgs.nixlore.dev>
In-Reply-To: <41343@nixpkgs.nixlore.dev>
References: <41343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41343#issuecomment-411327831
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why do you call this `s3CredentialsFile` if it's just a way to set arbitrary environment variables? How about calling it `environmentFile` and using `AWS_ACCESS_KEY_ID` and `AWS_SECRET_ACCESS_KEY` as example?
