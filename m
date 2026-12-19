From: "sarahec" <sarahec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-cloud-firestore: 2.34.2 -> 2.34.3
Date: Sat, 19 Dec 2026 21:22:55 +0000
Message-ID: <604754.c7874941500@nixpkgs.nixlore.dev>
In-Reply-To: <604754@nixpkgs.nixlore.dev>
References: <604754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604754#issuecomment-7874941500
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219212255.zage8eU0lCnYnQ06-kCqWHhxpUDZ55vigZgSV922kRo@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 604754`
Commit: `b9cbb19e4aa15f997bdc56b0579b6fa85813584f`

---
### `x86_64-linux`

  ❌ 2 packages failed to build:

- python314Packages.mmengine
- python314Packages.mmcv

  ✅ 85 packages built:

- gnome-frog
- humanbound
- dvc
- dvc-with-remotes
- mediagoblin
- adscan
- lasuite-meet
- lasuite-drive
- inventree
- aider-chat-with-playwright
- aider-chat
- aider-chat-with-bedrock
- lasuite-docs
- froide
- froide-govplan
- aider-chat-with-browser
- aider-chat-full
- aider-chat-with-help
- pretix
- pretalx
- python313Packages.aioaquarite
- python313Packages.celery
- python313Packages.django-lasuite
- python313Packages.django-google-analytics-app
- python313Packages.dvc-task
- python313Packages.django-celery-email
- python313Packages.celery-redbeat
- python313Packages.flower
- python313Packages.google-cloud-firestore
- python313Packages.django-structlog
- python313Packages.django-celery-results
- python313Packages.celery-batches
- python313Packages.celery-singleton
- python313Packages.django-raster
- python313Packages.djmail
- python313Packages.opentelemetry-instrumentation-celery
- python313Packages.django-filingcabinet
- python313Packages.tenant-schemas-celery
- python314Packages.aioaquarite
- python314Packages.celery
- python314Packages.celery-batches
- python314Packages.celery-redbeat
- python314Packages.celery-singleton
- python314Packages.django-celery-beat
- python314Packages.django-celery-email
- python314Packages.django-celery-results
- python314Packages.django-filingcabinet
- python314Packages.django-google-analytics-app
- python314Packages.django-lasuite
- python313Packages.django-celery-beat
- python313Packages.firebase-admin
- python314Packages.djmail
- python314Packages.django-structlog
- paperless-ngx
- python314Packages.dvc-task
- python314Packages.dvc
- python314Packages.dvc-hdfs
- python314Packages.flower
- python314Packages.google-cloud-firestore
- python314Packages.django-raster
- python314Packages.jupysql-plugin
- python314Packages.dvclive
- python314Packages.firebase-admin
- python314Packages.opentelemetry-instrumentation-celery
- python314Packages.ploomber-core
- python314Packages.posthog
- python314Packages.jupysql
- python314Packages.tenant-schemas-celery
- python313Packages.posthog
- python313Packages.ploomber-core
- tftui
- python313Packages.dvc
- python313Packages.dvc-hdfs
- python313Packages.dvclive
- python314Packages.swh-scheduler
- python313Packages.jupysql-plugin
- python313Packages.jupysql
- swh
- python313Packages.swh-scheduler
- vectorcode
- tests.home-assistant-components.vistapool
- vimPlugins.vectorcode-nvim
- python313Packages.mmcv
- python313Packages.mmengine
- weblate

---

python314Packages.mmengine
<pre>tests/test_visualizer/test_visualizer.py::TestVisualizer::test_chain_call
  /build/source/mmengine/visualization/visualizer.py:683: UserWarning: Warning: The circle is out of bounds, the drawn circle may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_bboxes
  /build/source/mmengine/visualization/visualizer.py:831: UserWarning: Warning: The polygon is out of bounds, the drawn polygon may not be in the image
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_draw_featmap
  /build/source/mmengine/visualization/visualizer.py:987: UserWarning: Since the spatial dimensions of overlaid_image: (3, 3) and featmap: torch.Size([4, 3]) are not same, the feature map will be interpolated. This may cause mismatch problems !
    warnings.warn(

tests/test_visualizer/test_visualizer.py::TestVisualizer::test_init
  /build/source/mmengine/utils/manager.py:113: UserWarning: &lt;class &#x27;mmengine.visualization.visualizer.Visualizer&#x27;&gt; instance named of test_save_dir has been created, the method `get_instance` should not accept any other arguments
    warnings.warn(

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED tests/test_runner/test_runner.py::TestRunner::test_test - FileNotFoundError: [Errno 2] No such file or directory: &#x27;/build/tmpwdk3win2...
= 1 failed, 767 passed, 121 skipped, 118 deselected, 331 warnings in 173.43s (0:02:53) =</pre>

---

## Note

`mmengine` test failure is handled by #600944
