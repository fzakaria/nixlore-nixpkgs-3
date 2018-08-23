From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: update default 5 -> 6
Date: Thu, 23 Aug 2018 22:47:59 +0000
Message-ID: <39986.c415595238@nixpkgs.nixlore.dev>
In-Reply-To: <39986@nixpkgs.nixlore.dev>
References: <39986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39986#issuecomment-415595238
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libxml2 is an optional dependency that is only used to support Windows .manifest files.
