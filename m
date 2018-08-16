From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: include docker-credential-gcloud script
Date: Thu, 16 Aug 2018 22:39:27 +0000
Message-ID: <44886.c413705582@nixpkgs.nixlore.dev>
In-Reply-To: <44886@nixpkgs.nixlore.dev>
References: <44886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44886#issuecomment-413705582
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

excerpt from https://github.com/GoogleCloudPlatform/docker-credential-gcr


> Note: docker-credential-gcr is primarily intended for users wishing to authenticate with GCR in the absence of gcloud, though they are not mutually exclusive. For normal development setups, users are encouraged to use gcloud auth configure-docker, instead.

@nicknovitski I'm fine re-opening the PR, it does not conflict with the other derivation so it's all good.
