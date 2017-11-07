From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_cassandra_fails_with_=E2=80=9CInvalid_yaml.=E2=80=9D_in_sta?= =?utf-8?q?ndard_configuration?=
Date: Tue, 07 Nov 2017 12:26:52 +0000
Message-ID: <31349.c342467417@nixpkgs.nixlore.dev>
In-Reply-To: <31349@nixpkgs.nixlore.dev>
References: <31349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31349#issuecomment-342467417
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The cassandra module and test need maintenance. They have been 'removed' more than a year ago for various reasons. See https://github.com/NixOS/nixpkgs/commit/52f21069d0495b4ea216909f9624d12cffe55fdf#diff-e94680bae33b250a648320fa541d7308

Apparently the default package does not support some of the options in the untested module.
