From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add intel-compute-runtime / Intel NEO driver stack
Date: Sun, 28 Jul 2019 14:18:48 +0000
Message-ID: <63705.c515766630@nixpkgs.nixlore.dev>
In-Reply-To: <63705@nixpkgs.nixlore.dev>
References: <63705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63705#issuecomment-515766630
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gloaming Just to be clear, standard OpenCL programs that don't themselves depend on Intel libraries should be able to work with any OpenCL runtime including this one. If this is not the case, something is wrong and needs to be addressed. I'm not familiar with the details but I'll try to give it a test.
