From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: procps-ng 3.3.13 source changed?
Date: Thu, 19 Apr 2018 17:51:54 +0000
Message-ID: <39154.c382824528@nixpkgs.nixlore.dev>
In-Reply-To: <39154@nixpkgs.nixlore.dev>
References: <39154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39154#issuecomment-382824528
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I did the update to 3.3.13, so I am also somewhat responsible O:))

**Curiously**:

* When forcing a refetch, I too get the new hash.
* Noticing 3.3.14 is available (including patches we were applying ourselves), I bumped the version... but the hash is still the same--the new one (`0l2xfm3vr8qpzvdnkcvmfj1rdw6lxx840zw9vp0z9f008y5fc31g`)!!

Perhaps `fetchFromGitLab` is broken, at least for this repository??

FWIW their website offers the following as the download URL:

`https://gitlab.com/procps-ng/procps/-/archive/v3.3.14/procps-v3.3.14.tar.bz2`

(compared to what we're using: `https://gitlab.com/procps-ng/procps/repository/archive.tar.gz?ref=v3.3.13`)

Hmm....
