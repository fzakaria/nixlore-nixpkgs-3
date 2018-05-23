From: "johnae" <johnae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: staruml: unable to load old files, broken devtools, locale warnings
Date: Wed, 23 May 2018 05:15:40 +0000
Message-ID: <40585.c391222864@nixpkgs.nixlore.dev>
In-Reply-To: <40585@nixpkgs.nixlore.dev>
References: <40585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40585#issuecomment-391222864
X-GitHub-Login: johnae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually my issue may have been resolved by reinstalling the custom package I was using - I believe it depended on an older version of glibc and so it was already in memory when libsystemd was loaded but ofc depending on a later glibc.
