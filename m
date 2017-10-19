From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tensorflow: dont include cudatoolkit unless cudaSupport is used
Date: Thu, 19 Oct 2017 12:40:57 +0000
Message-ID: <30548.c337895007@nixpkgs.nixlore.dev>
In-Reply-To: <30548@nixpkgs.nixlore.dev>
References: <30548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30548#issuecomment-337895007
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, should be irrelevant now -- if CUDA is not enabled TensorFlow shouldn't reference `cudatoolkit`. I can't test my merge on Darwin though -- I wait for Hydra to do that for me but appreciate any help.
