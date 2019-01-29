From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-support: Add Ubuntu bionic base images
Date: Tue, 29 Jan 2019 08:00:15 +0000
Message-ID: <54626.c458442910@nixpkgs.nixlore.dev>
In-Reply-To: <54626@nixpkgs.nixlore.dev>
References: <54626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54626#issuecomment-458442910
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test build the new images just run:

@GrahamcOfBorg build vmTools.diskImages.ubuntu1804i386
@GrahamcOfBorg build vmTools.diskImages.ubuntu1804x86_64
