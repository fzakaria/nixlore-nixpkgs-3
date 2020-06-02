From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] EC2 instance connect support
Date: Tue, 02 Jun 2020 01:45:57 +0000
Message-ID: <66463.c637218245@nixpkgs.nixlore.dev>
In-Reply-To: <66463@nixpkgs.nixlore.dev>
References: <66463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66463#issuecomment-637218245
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Considering the complexity of this package, the security impact, and the difficulty of testing this, I'm going to close this.

Note that upstream is [considering reimplementation in another language](https://github.com/aws/aws-ec2-instance-connect-config/issues/5). If that happens it might become a lot easier to package and more robust to general package churn, so we should reconsider then.
