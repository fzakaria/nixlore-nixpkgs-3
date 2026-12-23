From: "diogotcorreia" <diogotcorreia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: immich-machine-learning: OpenVINO increases memory usage on aarch64
Date: Wed, 23 Dec 2026 01:31:45 +0000
Message-ID: <605843.c7975031439@nixpkgs.nixlore.dev>
In-Reply-To: <605843@nixpkgs.nixlore.dev>
References: <605843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605843#issuecomment-7975031439
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My knowledge on OpenVINO and onnxruntime is limited. This seems like an issue to raise with the maintainers of onnxruntime (@puffnfresh @ck3d), or even upstream with Immich (ask them to provide a toggle?).
Alternatively, keeping your workaround seems fine, this seems like an optimization that might be out-of-scope for nixpkgs; but again, I don't know much about OpenVINO/onnxruntime.
