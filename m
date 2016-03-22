From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The python version of docker-registry is deprecated
Date: Tue, 22 Mar 2016 21:50:02 +0000
Message-ID: <14129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14129
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/docker/docker-registry; the replacement is https://github.com/docker/distribution

TODO:
- [ ] Package the Go version of the docker registry
- [ ] Update the docker-registry service to use the Go version
- [ ] Disable/remove the deprecated version of docker-registry

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14129
